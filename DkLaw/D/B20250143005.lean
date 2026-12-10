import DkLaw.Basic

namespace DkLaw.D.B20250143005
open DkLaw

def law : Law :=
  ⟨"B20250143005", "/eli/lta/2025/1430", "BEKH",
   "Bekendtgørelse om supplerende bestemmelser om konditionalitet og social konditionalitet for tilsagn om tilskud til miljøvenlige jordbrugsforanstaltninger og fastholdelse af vådområder m.v. og tilsagn ", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250143005
