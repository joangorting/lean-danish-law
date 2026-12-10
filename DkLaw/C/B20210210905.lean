import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260038829
import DkLaw.D.A20260047029
import DkLaw.D.A20260070029

namespace DkLaw.C.B20210210905
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038829", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20260038829", "23", 3⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260047029", "39", 1⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260070029", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20260070029", "24", 4⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

end DkLaw.C.B20210210905
