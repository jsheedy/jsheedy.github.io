# WebGPU Antigravity

A Rust-based WebGL application that renders a sphere of vertices on a full-screen canvas using WASM (via wgpu).

vibe coded with Google AntiGravity

## Prerequisites

- [Rust](https://www.rust-lang.org/tools/install)
- [wasm-pack](https://rustwasm.github.io/wasm-pack/installer/)

## Build and Run

1.  **Build the WASM package**:
    ```bash
    wasm-pack build --target web
    ```

2.  **Run a local server**:
    You can use any static file server. For example, with Python:
    ```bash
    python3 -m http.server
    ```

3.  **Open in Browser**:
    Open [http://localhost:8000](http://localhost:8000) in a modern browser.

## Development

- **Check code**:
  ```bash
  cargo check
  ```

## Using `just`

This project includes a `Justfile` for convenience.

1.  **Install Just**:
    ```bash
    cargo install just
    ```

2.  **Commands**:
    - `just install`: Install dependencies (wasm-pack)
    - `just build`: Build the project
    - `just run`: Build and run the project
    - `just check`: Check code

