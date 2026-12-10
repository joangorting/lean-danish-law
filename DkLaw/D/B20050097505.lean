import DkLaw.Basic

namespace DkLaw.D.B20050097505
open DkLaw

def law : Law :=
  ⟨"B20050097505", "/eli/lta/2005/975", "BEKH",
   "Bekendtgørelse om gensidig bistand inden for områderne direkte skatter og afgifter på forsikringspræmier mellem EU-medlemsstaterne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050097505
