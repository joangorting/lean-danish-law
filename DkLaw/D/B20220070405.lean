import DkLaw.Basic

namespace DkLaw.D.B20220070405
open DkLaw

def law : Law :=
  ⟨"B20220070405", "/eli/lta/2022/704", "BEKH",
   "Bekendtgørelse om godkendelse af dyrlæger til at foretage supplerende veterinærfaglige vurderinger med henblik på nedbringelse af antibiotikaforbruget i svinebesætninger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220070405
