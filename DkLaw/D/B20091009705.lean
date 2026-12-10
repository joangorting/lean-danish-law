import DkLaw.Basic

namespace DkLaw.D.B20091009705
open DkLaw

def law : Law :=
  ⟨"B20091009705", "/eli/retsinfo/2009/10097", "BEKH",
   "Bestemmelser om luftfartøjsdokumenter mv. for luftfartøjer, der ikke opereres i henhold til bestemmelser for erhvervsmæssig lufttransport", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20091009705
