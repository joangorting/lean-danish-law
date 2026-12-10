import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20210134729
import DkLaw.D.A20250129829
import DkLaw.D.A20260001329
import DkLaw.D.A20260095329

namespace DkLaw.C.A20260066329
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3", "A20210112229", "5", 0⟩, ⟨"§ 3", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20210134729", "17", 0⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 43 a, stk. 1", "A20250129829", "448 f", 0⟩, ⟨"§ 43 a, stk. 2", "A20250129829", "448 h", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260001329", "64", 0⟩, ⟨"§ 13, stk. 1", "A20260001329", "64 a", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 11 a, stk. 1", "A20260095329", "1", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "3 a", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "4 b", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "6", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "9 f", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "9 i", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "9 n", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "9 p", 0⟩, ⟨"§ 11 a, stk. 1", "A20260095329", "9 q", 0⟩, ⟨"§ 11 b", "A20260095329", "7", 0⟩, ⟨"§ 11 b", "A20260095329", "9 f", 0⟩, ⟨"§ 11 b", "A20260095329", "9 i", 0⟩, ⟨"§ 11 b", "A20260095329", "9 n", 0⟩, ⟨"§ 11 b", "A20260095329", "9 p", 0⟩, ⟨"§ 11 b", "A20260095329", "9 q", 0⟩, ⟨"§ 11 b", "A20260095329", "9", 1⟩, ⟨"§ 11 b", "A20260095329", "6", 0⟩, ⟨"§ 11 b", "A20260095329", "2", 4⟩, ⟨"§ 11 b", "A20260095329", "2", 5⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20260066329
