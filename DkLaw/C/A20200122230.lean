import DkLaw.Basic
import DkLaw.D.A20150109029
import DkLaw.D.A20230039529
import DkLaw.D.A20240028029
import DkLaw.D.A20240069129
import DkLaw.D.A20260036429
import DkLaw.D.A20260038129
import DkLaw.D.A20260064129
import DkLaw.D.A20260065829
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829

namespace DkLaw.C.A20200122230
open DkLaw

def extRefs_A20150109029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20150109029", "8", 0⟩]
def expectedExtFaults_A20150109029_0 : List ParaFault := []
theorem ext_verified_A20150109029_0 : checkExtParaRefsTo DkLaw.D.A20150109029.law extRefs_A20150109029_0 = expectedExtFaults_A20150109029_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230039529", "7", 1⟩, ⟨"§ 1, stk. 1", "A20230039529", "7", 3⟩, ⟨"§ 1, stk. 1", "A20230039529", "7", 4⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240028029", "147", 0⟩, ⟨"§ 1, stk. 1", "A20240028029", "148", 0⟩, ⟨"§ 1, stk. 1", "A20240028029", "123", 0⟩, ⟨"§ 1, stk. 1", "A20240028029", "124", 0⟩, ⟨"§ 1, stk. 1", "A20240028029", "126", 0⟩, ⟨"§ 1, stk. 1", "A20240028029", "136", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240069129", "16", 1⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260036429", "27", 4⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260038129", "66 k", 1⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "42", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "118", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "119", 1⟩, ⟨"§ 1, stk. 1", "A20260064129", "120", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260064129 § 42", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20260064129 § 119", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20260064129 § 120", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260065829", "45", 1⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "22", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "25 a", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "27", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "27 b", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20260079329 § 27", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "75 h", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.A20200122230
