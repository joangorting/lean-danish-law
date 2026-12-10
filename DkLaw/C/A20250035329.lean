import DkLaw.Basic
import DkLaw.D.A20210180729
import DkLaw.D.A20220002929
import DkLaw.D.A20240020929

namespace DkLaw.C.A20250035329
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 15 a", "A20210180729", "81", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 10", "A20220002929", "4", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240020929", "37", 7⟩, ⟨"§ 9, stk. 2", "A20240020929", "37", 8⟩, ⟨"§ 9, stk. 4", "A20240020929", "38", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

end DkLaw.C.A20250035329
