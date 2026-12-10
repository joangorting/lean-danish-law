import DkLaw.Basic
import DkLaw.D.A20250103829
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029
import DkLaw.D.A20260065829
import DkLaw.D.A20260070029
import DkLaw.D.A20260087029

namespace DkLaw.C.B20240072005
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 1", "A20250103829", "22 c", 0⟩, ⟨"§ 1", "A20250103829", "44 a", 6⟩, ⟨"§ 1", "A20250103829", "80", 2⟩, ⟨"§ 1", "A20250103829", "81 b", 4⟩, ⟨"§ 1", "A20250103829", "87", 2⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 1", "A20260036629", "1", 8⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 1", "A20260044029", "1", 6⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := [⟨"§ 1", "A20260044029 § 1, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 1", "A20260065829", "1", 2⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 1", "A20260070029", "1", 4⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1", "A20260087029", "22 a", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 1", "A20260087029 § 22 a", "repealed_para"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20240072005
