import DkLaw.Basic

namespace DkLaw.D.B20100966305
open DkLaw

def law : Law :=
  ⟨"B20100966305", "/eli/retsinfo/2010/9663", "BEKH",
   "Bestemmelser om standardmasser til brug for planlægning af flyvning med luftfartøjer, der ikke opereres i henhold til bestemmelser for erhvervsmæssig lufttransport", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100966305
