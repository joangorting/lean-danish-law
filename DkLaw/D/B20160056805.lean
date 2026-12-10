import DkLaw.Basic

namespace DkLaw.D.B20160056805
open DkLaw

def law : Law :=
  ⟨"B20160056805", "/eli/lta/2016/568", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om brandværnsforanstaltninger for forsamlingstelte, salgsområder og campingområder, der ikke er omfattet af campingreglementet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160056805
