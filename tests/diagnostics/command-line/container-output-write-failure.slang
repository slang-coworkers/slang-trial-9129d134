// A container output (`.slang-module`, `.zip`) that cannot be written must fail the compilation
// with E00004, on both the full-compile path and the `-skip-codegen` path.

//DIAGNOSTIC_TEST:SIMPLE(filecheck=CHECK1):-o nonexistent-container-write-failure-dir/x.slang-module
//CHECK1: result code = -1
//CHECK1: error[E00004]: cannot write output file 'nonexistent-container-write-failure-dir/x.slang-module'

//DIAGNOSTIC_TEST:SIMPLE(filecheck=CHECK2):-target spirv -stage compute -entry main -o nonexistent-container-write-failure-dir/x.zip
//CHECK2: result code = -1
//CHECK2: error[E00004]: cannot write output file 'nonexistent-container-write-failure-dir/x.zip'

//DIAGNOSTIC_TEST:SIMPLE(filecheck=CHECK3):-skip-codegen -o nonexistent-container-write-failure-dir/x.slang-module
//CHECK3: result code = -1
//CHECK3: error[E00004]: cannot write output file 'nonexistent-container-write-failure-dir/x.slang-module'

[numthreads(1, 1, 1)]
void main()
{
}
