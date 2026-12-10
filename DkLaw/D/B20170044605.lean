import DkLaw.Basic

namespace DkLaw.D.B20170044605
open DkLaw

def law : Law :=
  ⟨"B20170044605", "/eli/lta/2017/446", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om vurdering af virkning på miljøet (VVM) ved projekter om etablering m.v. af elproduktionsanlæg på havet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170044605
