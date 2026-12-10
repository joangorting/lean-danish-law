import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20240116229
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129
import DkLaw.D.A20260040229

namespace DkLaw.C.A20250032129
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 26, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 26, stk. 3", "A20210112229", "7", 0⟩, ⟨"§ 39", "A20210112229", "5", 0⟩, ⟨"§ 39", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 7", "A20240116229", "4", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 69 a", "A20250020629", "1 a", 0⟩, ⟨"§ 74, stk. 3", "A20250020629", "1", 2⟩, ⟨"§ 74, stk. 3", "A20250020629", "1", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250033129", "7", 0⟩, ⟨"§ 6, stk. 2", "A20250033129", "7", 0⟩, ⟨"§ 99, stk. 5", "A20250033129", "231", 0⟩, ⟨"§ 101, stk. 2", "A20250033129", "239", 0⟩, ⟨"§ 117 a", "A20250033129", "229 a", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 41, stk. 2", "A20260040229", "7", 2⟩, ⟨"§ 41, stk. 2", "A20260040229", "7", 3⟩, ⟨"§ 41, stk. 2", "A20260040229", "7", 4⟩, ⟨"§ 42, stk. 5", "A20260040229", "99 a", 0⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20250032129
