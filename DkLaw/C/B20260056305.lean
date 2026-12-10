import DkLaw.Basic
import DkLaw.D.A20230039529
import DkLaw.D.A20240028029
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029
import DkLaw.D.A20260097529

namespace DkLaw.C.B20260056305
open DkLaw

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20230039529", "7", 1⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240028029", "126", 0⟩, ⟨"§ 3, stk. 2", "A20240028029", "133", 0⟩, ⟨"§ 3, stk. 2", "A20240028029", "134", 0⟩, ⟨"§ 3, stk. 2", "A20240028029", "136", 0⟩, ⟨"§ 3, stk. 2", "A20240028029", "149", 0⟩, ⟨"§ 3, stk. 2", "A20240028029", "154", 0⟩, ⟨"§ 4, stk. 2", "A20240028029", "198", 0⟩, ⟨"§ 21, stk. 1", "A20240028029", "120", 0⟩, ⟨"§ 21, stk. 1", "A20240028029", "126", 0⟩, ⟨"§ 34, stk. 2", "A20240028029", "75", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260079329", "74", 0⟩, ⟨"§ 3, stk. 2", "A20260079329", "74 a", 0⟩, ⟨"§ 3, stk. 2", "A20260079329", "74 f", 0⟩, ⟨"§ 3, stk. 2", "A20260079329", "74 h", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260080829", "74 n", 0⟩, ⟨"§ 3, stk. 2", "A20260080829", "75 h", 0⟩, ⟨"§ 4, stk. 2", "A20260080829", "79", 1⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260097029", "16", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "3", 2⟩, ⟨"§ 3, stk. 2", "A20260097029", "3", 3⟩, ⟨"§ 3, stk. 2", "A20260097029", "3", 4⟩, ⟨"§ 3, stk. 2", "A20260097029", "3", 5⟩, ⟨"§ 3, stk. 2", "A20260097029", "1", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "48", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "26 g", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260097529", "26", 2⟩, ⟨"§ 14, stk. 2", "A20260097529", "26", 4⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.B20260056305
