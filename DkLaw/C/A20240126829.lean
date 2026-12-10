import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250103129
import DkLaw.D.A20260089629

namespace DkLaw.C.A20240126829
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 2", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 2", "A20210112229", "5", 1⟩, ⟨"§ 4, stk. 2", "A20210112229", "5", 1⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 39, stk. 3", "A20250103129", "11", 0⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20260089629", "187", 0⟩, ⟨"§ 8, stk. 2", "A20260089629", "53", 0⟩, ⟨"§ 8, stk. 2", "A20260089629", "54 a", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20240126829
