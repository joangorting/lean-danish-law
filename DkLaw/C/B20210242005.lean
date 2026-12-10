import DkLaw.Basic
import DkLaw.D.A20260080729
import DkLaw.D.A20260097029
import DkLaw.D.B20240119105
import DkLaw.D.B20260100405

namespace DkLaw.C.B20210242005
open DkLaw

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 8", "A20260080729", "15", 0⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260097029", "26 r", 2⟩, ⟨"§ 2, stk. 3", "A20260097029", "26 h", 0⟩, ⟨"§ 2, stk. 3", "A20260097029", "26 r", 2⟩, ⟨"§ 3, stk. 1", "A20260097029", "26 r", 2⟩, ⟨"§ 3, stk. 1", "A20260097029", "2", 0⟩, ⟨"§ 3, stk. 1", "A20260097029", "4", 0⟩, ⟨"§ 3, stk. 1", "A20260097029", "7 a", 0⟩, ⟨"§ 3, stk. 1", "A20260097029", "10", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "26 r", 2⟩, ⟨"§ 3, stk. 2", "A20260097029", "2", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "4", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "7 a", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "10", 0⟩, ⟨"§ 4, stk. 1", "A20260097029", "26 r", 2⟩, ⟨"§ 5", "A20260097029", "26 s", 0⟩, ⟨"§ 5", "A20260097029", "26 r", 2⟩, ⟨"§ 6, stk. 1", "A20260097029", "26 s", 1⟩, ⟨"§ 6, stk. 1", "A20260097029", "26 s", 7⟩, ⟨"§ 6, stk. 3", "A20260097029", "26 s", 7⟩, ⟨"§ 8", "A20260097029", "26 s", 10⟩, ⟨"§ 9, stk. 1", "A20260097029", "26 s", 2⟩, ⟨"§ 9, stk. 2", "A20260097029", "26", 3⟩, ⟨"§ 11", "A20260097029", "26", 3⟩, ⟨"§ 11", "A20260097029", "26 s", 2⟩, ⟨"§ 12", "A20260097029", "26 s", 5⟩, ⟨"§ 13, stk. 1", "A20260097029", "26 s", 0⟩, ⟨"§ 13, stk. 1", "A20260097029", "26 t", 1⟩, ⟨"§ 13, stk. 2", "A20260097029", "26 t", 2⟩, ⟨"§ 13, stk. 2", "A20260097029", "26 s", 0⟩, ⟨"§ 13, stk. 3", "A20260097029", "26 t", 2⟩, ⟨"§ 14, stk. 1", "A20260097029", "26 t", 1⟩, ⟨"Indledning (hjemmel)", "A20260097029", "26 u", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := [⟨"§ 9, stk. 2", "A20260097029 § 26", "repealed_para"⟩, ⟨"§ 11", "A20260097029 § 26", "repealed_para"⟩]
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_B20240119105_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "B20240119105", "19", 0⟩]
def expectedExtFaults_B20240119105_0 : List ParaFault := []
theorem ext_verified_B20240119105_0 : checkExtParaRefsTo DkLaw.D.B20240119105.law extRefs_B20240119105_0 = expectedExtFaults_B20240119105_0 := by decide +kernel

def extRefs_B20260100405_0 : List ExtParaRef := [⟨"§ 15, stk. 4", "B20260100405", "49", 6⟩]
def expectedExtFaults_B20260100405_0 : List ParaFault := [⟨"§ 15, stk. 4", "B20260100405 § 49, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_B20260100405_0 : checkExtParaRefsTo DkLaw.D.B20260100405.law extRefs_B20260100405_0 = expectedExtFaults_B20260100405_0 := by decide +kernel

end DkLaw.C.B20210242005
