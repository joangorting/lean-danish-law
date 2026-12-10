import DkLaw.Basic
import DkLaw.D.A19840013130
import DkLaw.D.A20260097529
import DkLaw.D.B20260083005

namespace DkLaw.C.B20190021905
open DkLaw

def extRefs_A19840013130_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A19840013130", "4", 0⟩]
def expectedExtFaults_A19840013130_0 : List ParaFault := []
theorem ext_verified_A19840013130_0 : checkExtParaRefsTo DkLaw.D.A19840013130.law extRefs_A19840013130_0 = expectedExtFaults_A19840013130_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 1", "A20260097529", "1 a", 0⟩, ⟨"§ 1", "A20260097529", "1 b", 0⟩, ⟨"§ 3, stk. 5", "A20260097529", "29", 0⟩, ⟨"§ 5, stk. 4", "A20260097529", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20260097529", "21 a", 2⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

def extRefs_B20260083005_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "B20260083005", "6", 1⟩, ⟨"§ 2, stk. 6", "B20260083005", "25", 0⟩, ⟨"§ 2, stk. 6", "B20260083005", "27", 0⟩, ⟨"§ 3, stk. 2", "B20260083005", "33", 0⟩, ⟨"§ 3, stk. 2", "B20260083005", "37", 0⟩, ⟨"§ 4, stk. 1", "B20260083005", "34", 1⟩, ⟨"§ 4, stk. 2", "B20260083005", "1", 1⟩, ⟨"§ 4, stk. 3", "B20260083005", "34", 2⟩, ⟨"§ 4, stk. 5", "B20260083005", "42", 2⟩, ⟨"§ 5, stk. 1", "B20260083005", "11", 1⟩, ⟨"§ 5, stk. 2", "B20260083005", "11", 2⟩]
def expectedExtFaults_B20260083005_0 : List ParaFault := []
theorem ext_verified_B20260083005_0 : checkExtParaRefsTo DkLaw.D.B20260083005.law extRefs_B20260083005_0 = expectedExtFaults_B20260083005_0 := by decide +kernel

end DkLaw.C.B20190021905
