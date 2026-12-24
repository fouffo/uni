use std::process::{Command, Stdio};
use std::io::Write;
use rand;

fn swap(mat: &mut Vec<Vec<f32>>, r1: usize, r2: usize) {
    let temp = mat[r1].clone();
    mat[r1] = mat[r2].clone();
    mat[r2] = temp;
}

fn modify(mut mat: Vec<Vec<f32>>, r1: usize, r2: usize, level: usize) -> Vec<Vec<f32>> {
    if mat[r2][level] == 0.0 {
        return mat;
    }
    let fact = mat[r2][level] / mat[r1][level];
    for index in 1 .. mat[r2].len() {
        mat[r2][index] -= mat[r1][index] * fact;
    }
    mat[r2][level] = 0.0;
    mat
}

fn gauss(mut mat: Vec<Vec<f32>>) -> (Vec<Vec<f32>>, f32){
    let mut det = 1.0;
    for row_idx in 0 .. mat.len() {
        for proper_row_finder_idx in row_idx .. mat.len() {
            if mat[proper_row_finder_idx][row_idx] != 0.0 {
                swap(&mut mat, row_idx, proper_row_finder_idx);
                det *= -1.0;
                break;
            } 
        }

        for row_to_modify in (row_idx + 1) .. mat.len() {
            mat = modify(mat, row_idx, row_to_modify, row_idx);
        }
    }
    let mut level = 0;
    for row_idx in 0 .. mat.len() {
        for col_idx in level .. mat[row_idx].len() {
            if mat[row_idx][col_idx] != 0.0 {
                level = col_idx;
                break;
            }
        }
        det *= mat[row_idx][level];
    }
    (mat, det)
}

fn to_typst_mat(mat: &Vec<Vec<f32>>) -> String {
    let mut typst_mat = String::from("$mat(");
    for row in mat {
        for val in row {
            typst_mat += &*format!("{},", val);
        }
        typst_mat = typst_mat.strip_suffix(",").unwrap().into();
        typst_mat += ";";
    }
    typst_mat += ")$";
    typst_mat
}

fn render(mat1: &Vec<Vec<f32>>, mat2: &Vec<Vec<f32>>) {
    let typst_page_settings = "#set page(width: auto, height:auto, margin: 0.5cm)\n";
    let typst_mat_start = &*to_typst_mat(mat1);
    let typst_arrow = "$stretch(->)^\"Gauss\"$";
    let typst_mat_res = &*to_typst_mat(mat2);

    let mut shell = Command::new("sh");

    let mut typst = shell.arg("-c").arg("typst compile --ppi 600 - mat.png").stdin(Stdio::piped()).spawn().unwrap();

    let stdin = typst.stdin.as_mut().unwrap();
    let _ = stdin.write_all((typst_page_settings.to_owned() + typst_mat_start + typst_arrow + typst_mat_res).as_bytes());
    shell.arg("-c").arg("viu mat.png").output().unwrap().stdout;
}

fn gen_mat(w: usize, h: usize) -> Vec<Vec<f32>> {
    let mut mat: Vec<Vec<f32>> = Vec::new();
    for row_idx in 0..h {
        mat.push(Vec::new());
        for _col_idx in 0..w {
            mat[row_idx].push((rand::random::<i8>() % 8) as f32 * 1.0);
        }
    }
    mat
}

fn main() {
     let mat: Vec<Vec<f32>> = gen_mat(6, 6);
//     let mat: Vec<Vec<f32>> = Vec::from([
//        Vec::from([1.0, 2.0, 3.0, 6.0]),
//        Vec::from([4.0, 5.0, 6.0, 15.]),
//        Vec::from([5.0, 7.0, 9.0, 21.0])
//    ]);

    let res = gauss(mat.clone());

    render(&mat, &res.0);
    println!("Determinant: {}", res.1)
}
