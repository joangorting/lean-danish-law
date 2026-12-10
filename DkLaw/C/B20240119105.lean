import DkLaw.Basic
import DkLaw.D.A20200012129
import DkLaw.D.A20230118129
import DkLaw.D.A20240124329
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029
import DkLaw.D.B20260003805

namespace DkLaw.C.B20240119105
open DkLaw

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20200012129", "4", 0⟩, ⟨"§ 1, stk. 2", "A20200012129", "6", 0⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := []
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230118129", "5", 0⟩, ⟨"§ 1, stk. 2", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 13, stk. 4", "A20240124329", "10 a", 0⟩, ⟨"§ 13, stk. 4", "A20240124329", "12 a", 0⟩, ⟨"§ 13, stk. 4", "A20240124329", "29 a", 0⟩, ⟨"§ 14, stk. 5", "A20240124329", "18", 5⟩, ⟨"§ 14, stk. 6", "A20240124329", "10 a", 0⟩, ⟨"§ 14, stk. 6", "A20240124329", "12 a", 0⟩, ⟨"§ 14, stk. 6", "A20240124329", "29 a", 0⟩, ⟨"§ 14, stk. 8", "A20240124329", "10 a", 0⟩, ⟨"§ 14, stk. 8", "A20240124329", "12 a", 0⟩, ⟨"§ 14, stk. 8", "A20240124329", "29 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 33", "A20260080829", "74", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "1", 0⟩, ⟨"§ 13, stk. 1", "A20260097029", "32 h", 0⟩, ⟨"§ 13, stk. 4", "A20260097029", "32 i", 3⟩, ⟨"§ 14, stk. 1", "A20260097029", "32 i", 1⟩, ⟨"§ 14, stk. 2", "A20260097029", "32 i", 1⟩, ⟨"§ 14, stk. 6", "A20260097029", "32 i", 3⟩, ⟨"§ 15", "A20260097029", "32 i", 1⟩, ⟨"§ 16, stk. 1", "A20260097029", "32 j", 1⟩, ⟨"§ 16, stk. 1", "A20260097029", "32 i", 2⟩, ⟨"§ 18, stk. 2", "A20260097029", "3", 0⟩, ⟨"§ 18, stk. 2", "A20260097029", "6", 2⟩, ⟨"§ 18, stk. 2", "A20260097029", "6", 3⟩, ⟨"§ 18, stk. 2", "A20260097029", "7", 0⟩, ⟨"§ 19, stk. 1", "A20260097029", "26 t", 0⟩, ⟨"§ 19, stk. 2", "A20260097029", "26 s", 0⟩, ⟨"§ 20, stk. 1", "A20260097029", "26 t", 1⟩, ⟨"§ 27, stk. 1", "A20260097029", "48 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260097029", "32 f", 0⟩, ⟨"Indledning (hjemmel)", "A20260097029", "32 k", 1⟩, ⟨"Indledning (hjemmel)", "A20260097029", "48 g", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_B20260003805_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20260003805", "10", 0⟩]
def expectedExtFaults_B20260003805_0 : List ParaFault := []
theorem ext_verified_B20260003805_0 : checkExtParaRefsTo DkLaw.D.B20260003805.law extRefs_B20260003805_0 = expectedExtFaults_B20260003805_0 := by decide +kernel

end DkLaw.C.B20240119105
