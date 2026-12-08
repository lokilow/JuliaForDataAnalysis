# Chapter 3 exercises

## Exercise 1
methods(repeat)
# # 10 methods for generic function repeat from Base:
# -  repeat(s::String, r::Union{Int128, Int16, Int32, Int64, Int8, UInt128, UInt16, UInt32, UInt64, UInt8}) in Base at strings/substring.jl:269
# -  repeat(c::Char, r::Union{Int128, Int16, Int32, Int64, Int8, UInt128, UInt16, UInt32, UInt64, UInt8}) in Base at strings/string.jl:586
# -  repeat(s::Union{SubString{String}, String}, r::Integer) in Base at strings/substring.jl:271
# -  repeat(str::Base.AnnotatedString, r::Integer) in Base at strings/annotated.jl:285
# -  repeat(str::SubString{<:Base.AnnotatedString}, r::Integer) in Base at strings/annotated.jl:308
# -  repeat(s::AbstractString, r::Integer) in Base at strings/basic.jl:756
# -  repeat(c::Base.AnnotatedChar, r::Integer) in Base at strings/annotated.jl:311
# -  repeat(c::AbstractChar, r::Integer) in Base at strings/string.jl:600
# -  repeat(A::AbstractArray; inner, outer) in Base at abstractarraymath.jl:478
# -  repeat(A::AbstractArray, counts...) in Base at abstractarraymath.jl:441

# Julia only lists 4 examples, not the 10 methods above. That's because there are more implementations for performance - by being more explicit with types, there can be specific implementations for those types
# help?> repeat

#   repeat(A::AbstractArray; inner=ntuple(Returns(1), ndims(A)), outer=ntuple(Returns(1), ndims(A)))

#   repeat(A::AbstractArray, counts::Integer...)

#   repeat(c::AbstractChar, r::Integer)::String

#   repeat(s::AbstractString, r::Integer)

## Exercise 2


## Exercise 3


## Exercise 5


## Exercise 6


## Exercise 7


## Exercise 8


## Exercise 9


## Exercise 10
