# Create a multidimensional array in Julia
# This creates a 3D array as an example
array_3d = Array{Int64, 3}(undef, 3, 4, 2)

# Fill the array with some values
for i in 1:3
    for j in 1:4
        for k in 1:2
            array_3d[i, j, k] = i * 100 + j * 10 + k
        end
    end
end

# Print the array to verify
println("3D Array:")
println(array_3d)

# Create another multidimensional array - a 2x3x4x2 array
array_4d = rand(Float64, 2, 3, 4, 2)
println("\n4D Array shape: ", size(array_4d))

# Generate a random filename
random_filename = "array_data_" * string(floor(Int, time() * 1000000)) * ".dat"

# Save the arrays using Julia's serialize functionality
using Serialization
open(random_filename, "w") do io
    serialize(io, array_3d)
    serialize(io, array_4d)
end

println("Arrays saved to: ", random_filename)

# You can also save in JLD2 format which is more efficient for arrays
# First, we'd need to install the JLD2 package:
# using Pkg; Pkg.add("JLD2")
# using JLD2
# 
# jld2_filename = "array_data_" * string(floor(Int, time() * 1000000)) * ".jld2"
# @save jld2_filename array_3d array_4d
# println("Arrays also saved in JLD2 format to: ", jld2_filename)