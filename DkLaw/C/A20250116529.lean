import DkLaw.Basic
import DkLaw.D.A20250020629
import DkLaw.D.A20250103129
import DkLaw.D.A20250110729
import DkLaw.D.A20250113529
import DkLaw.D.A20260001329

namespace DkLaw.C.A20250116529
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 7 b, stk. 2", "A20250020629", "7 a", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := [⟨"§ 7 b, stk. 2", "A20250020629 § 7 a", "missing_para"⟩]
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250103129", "8", 0⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20250110729_0 : List ExtParaRef := [⟨"§ 7 b, stk. 1", "A20250110729", "3", 0⟩]
def expectedExtFaults_A20250110729_0 : List ParaFault := []
theorem ext_verified_A20250110729_0 : checkExtParaRefsTo DkLaw.D.A20250110729.law extRefs_A20250110729_0 = expectedExtFaults_A20250110729_0 := by decide +kernel

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20250113529", "23 a", 0⟩, ⟨"§ 11, stk. 2", "A20250113529", "23 a", 0⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260001329", "5", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20250116529
