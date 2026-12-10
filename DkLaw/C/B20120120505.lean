import DkLaw.Basic
import DkLaw.D.A20170052129
import DkLaw.D.A20240124329
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029

namespace DkLaw.C.B20120120505
open DkLaw

def extRefs_A20170052129_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20170052129", "1", 0⟩]
def expectedExtFaults_A20170052129_0 : List ParaFault := []
theorem ext_verified_A20170052129_0 : checkExtParaRefsTo DkLaw.D.A20170052129.law extRefs_A20170052129_0 = expectedExtFaults_A20170052129_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3", "A20240124329", "15 c", 0⟩, ⟨"§ 5, stk. 4", "A20240124329", "29 a", 0⟩, ⟨"§ 5, stk. 6", "A20240124329", "10 a", 0⟩, ⟨"§ 5, stk. 6", "A20240124329", "12 a", 0⟩, ⟨"§ 5, stk. 6", "A20240124329", "29 a", 0⟩, ⟨"§ 6", "A20240124329", "15 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260080729", "1 a", 0⟩, ⟨"§ 5, stk. 6", "A20260080729", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20260080729", "18", 2⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260080829", "74", 0⟩, ⟨"§ 5, stk. 6", "A20260080829", "74 j", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 j", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 j", 9⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 5, stk. 6", "A20260097029", "4 a", 3⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := [⟨"§ 5, stk. 6", "A20260097029 § 4 a", "missing_para"⟩]
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20120120505
