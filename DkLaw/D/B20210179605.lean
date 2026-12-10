import DkLaw.Basic

namespace DkLaw.D.B20210179605
open DkLaw

def law : Law :=
  ⟨"B20210179605", "/eli/lta/2021/1796", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om midlertidige regler og retningslinjer for dagtilbud og om forholdet mellem almindelig undervisning og nødundervisning omfattet af covid-19 foranstaltni", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210179605
