import DkLaw.Basic

namespace DkLaw.D.B20010085905
open DkLaw

def law : Law :=
  ⟨"B20010085905", "/eli/lta/2001/859", "BEKH",
   "Bekendtgørelse om udnævnelse og afskedigelse m.v. af tjenestemænd i institutioner under IT- og Forskningsministeriet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010085905
