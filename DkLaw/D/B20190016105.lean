import DkLaw.Basic

namespace DkLaw.D.B20190016105
open DkLaw

def law : Law :=
  ⟨"B20190016105", "/eli/lta/2019/161", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om landsplandirektiv for udvalgsvarehandel i tilknytning til en større virksomhed (Bestseller) i Brande med særlig erhvervsmæssig betydning", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190016105
