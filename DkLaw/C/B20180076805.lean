import DkLaw.Basic
import DkLaw.D.A20230049429
import DkLaw.D.A20260038829
import DkLaw.D.A20260047029
import DkLaw.D.A20260062429
import DkLaw.D.A20260070029

namespace DkLaw.C.B20180076805
open DkLaw

def extRefs_A20230049429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230049429", "12", 6⟩]
def expectedExtFaults_A20230049429_0 : List ParaFault := []
theorem ext_verified_A20230049429_0 : checkExtParaRefsTo DkLaw.D.A20230049429.law extRefs_A20230049429_0 = expectedExtFaults_A20230049429_0 := by decide +kernel

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"§ 10, stk. 9", "A20260038829", "1", 0⟩, ⟨"§ 18", "A20260038829", "8 a", 1⟩, ⟨"§ 18", "A20260038829", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260038829", "17 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260038829", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20260038829", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20260038829", "30 b", 0⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"§ 10, stk. 9", "A20260047029", "1", 0⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 14, stk. 4", "A20260062429", "61", 0⟩, ⟨"§ 14, stk. 4", "A20260062429", "63", 0⟩, ⟨"§ 14, stk. 4", "A20260062429", "69", 1⟩, ⟨"§ 18", "A20260062429", "61", 0⟩, ⟨"§ 18", "A20260062429", "63", 0⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 10, stk. 9", "A20260070029", "1", 0⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20180076805
