import DkLaw.Basic
import DkLaw.D.A20090097829
import DkLaw.D.A20200090830
import DkLaw.D.A20210079429
import DkLaw.D.A20220034130
import DkLaw.D.A20250129829
import DkLaw.D.A20260020729
import DkLaw.D.A20260028529

namespace DkLaw.C.A20200128129
open DkLaw

def extRefs_A20090097829_0 : List ExtParaRef := [⟨"§ 4 b, stk. 1", "A20090097829", "3", 2⟩]
def expectedExtFaults_A20090097829_0 : List ParaFault := []
theorem ext_verified_A20090097829_0 : checkExtParaRefsTo DkLaw.D.A20090097829.law extRefs_A20090097829_0 = expectedExtFaults_A20090097829_0 := by decide +kernel

def extRefs_A20200090830_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20200090830", "20", 1⟩]
def expectedExtFaults_A20200090830_0 : List ParaFault := []
theorem ext_verified_A20200090830_0 : checkExtParaRefsTo DkLaw.D.A20200090830.law extRefs_A20200090830_0 = expectedExtFaults_A20200090830_0 := by decide +kernel

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 5, stk. 6", "A20210079429", "29", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := []
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20220034130", "103", 1⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 6 b, stk. 1", "A20250129829", "559 a", 0⟩, ⟨"§ 6 b, stk. 7", "A20250129829", "559 a", 0⟩, ⟨"§ 16, stk. 4", "A20250129829", "559 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 5, stk. 12", "A20260020729", "160 k", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 4 a, stk. 1", "A20260028529", "42 k", 5⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20200128129
