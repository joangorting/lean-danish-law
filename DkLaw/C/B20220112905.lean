import DkLaw.Basic
import DkLaw.D.A20210079429
import DkLaw.D.A20240057229

namespace DkLaw.C.B20220112905
open DkLaw

def extRefs_A20210079429_0 : List ExtParaRef := [⟨"§ 1", "A20210079429", "93", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "26", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "33", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "35", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "36", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "38", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "38 c", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "38 d", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "38 f", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "58", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "72", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "74", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "75", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "81", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "83", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "84", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "92", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "99", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "102", 0⟩, ⟨"§ 8, stk. 1", "A20210079429", "107", 0⟩, ⟨"§ 11", "A20210079429", "94", 6⟩, ⟨"Indledning (hjemmel)", "A20210079429", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20210079429", "100", 0⟩]
def expectedExtFaults_A20210079429_0 : List ParaFault := [⟨"§ 11", "A20210079429 § 94, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20210079429_0 : checkExtParaRefsTo DkLaw.D.A20210079429.law extRefs_A20210079429_0 = expectedExtFaults_A20210079429_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20240057229", "5 m", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

end DkLaw.C.B20220112905
