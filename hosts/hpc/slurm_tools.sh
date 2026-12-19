srun2() {
    if [ -z "$1" ]; then
        echo "$0 requires one argument (number of cpus)"
        return 1
    fi
    srun --ntasks=1 --time=08:00:00 --mem=16G --pty --cpus-per-task $1 bash
}
salloc2() {
    salloc --ntasks=1 --time=08:00:00 --mem=16G --cpus-per-task
}
sinfo2() {
    sinfo -N -o "%9n | %9P | %9T | %6z | a/i/o/t=%13C | %06e/%07m | maxt=%11l | gres=%22G | reason=%6E | feat=%b"
}
sreset() {
	unset $(env | grep --color=never SLURM | cut -d= -f1)
}
