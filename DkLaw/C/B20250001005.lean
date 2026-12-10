import DkLaw.Basic
import DkLaw.D.A20160061830
import DkLaw.D.A20210112229
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250001005
open DkLaw

def extRefs_A20160061830_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20160061830", "1", 0⟩, ⟨"§ 3, stk. 5", "A20160061830", "1", 0⟩]
def expectedExtFaults_A20160061830_0 : List ParaFault := []
theorem ext_verified_A20160061830_0 : checkExtParaRefsTo DkLaw.D.A20160061830.law extRefs_A20160061830_0 = expectedExtFaults_A20160061830_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20210112229", "5", 1⟩, ⟨"§ 3, stk. 5", "A20210112229", "5", 1⟩, ⟨"§ 12, stk. 2", "A20210112229", "5", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "25 a", 0⟩, ⟨"§ 3, stk. 1", "A20260089629", "25 a", 1⟩, ⟨"§ 4, stk. 1", "A20260089629", "6", 0⟩, ⟨"§ 5, stk. 2", "A20260089629", "25 a", 1⟩, ⟨"§ 5, stk. 4", "A20260089629", "19", 0⟩, ⟨"§ 6", "A20260089629", "25 a", 1⟩, ⟨"§ 11, stk. 1", "A20260089629", "25 a", 1⟩, ⟨"§ 11, stk. 1", "A20260089629", "12", 0⟩, ⟨"§ 13", "A20260089629", "14", 0⟩, ⟨"§ 17, stk. 1", "A20260089629", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "25 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "25 b", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250001005
