import DkLaw.Basic

namespace DkLaw.D.B20140043105
open DkLaw

def law : Law :=
  ⟨"B20140043105", "/eli/lta/2014/431", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om straffebestemmelser for overtrædelse af visse bestemmelser i Kommissionens forordning (EU) nr. 1031/2010 af 12. november 2010 om det tidsmæssige og adm", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140043105
