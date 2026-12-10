import DkLaw.Basic

namespace DkLaw.D.B20080071305
open DkLaw

def law : Law :=
  ⟨"B20080071305", "/eli/lta/2008/713", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forsikringsselskaber, der kan tegne ansvarsforsikring for luftfartøjer efter § 130 i lov om luftfart", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080071305
