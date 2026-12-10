import DkLaw.Basic

namespace DkLaw.D.B19880005305
open DkLaw

def law : Law :=
  ⟨"B19880005305", "/eli/lta/1988/53", "BEKH",
   "Bekendtgørelse om godkendelse af frikommuneregulativ nr. 8 for Hobro Kommune om opførelse af kommunale iværksætterhuse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19880005305
