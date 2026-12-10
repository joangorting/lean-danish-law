import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20240100829
import DkLaw.D.A20260089629

namespace DkLaw.C.B20210217605
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 1", "A20210112229", "5", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 8", "A20240100829", "17", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1", "A20260089629", "6", 0⟩, ⟨"§ 1", "A20260089629", "18", 0⟩, ⟨"§ 3, stk. 3", "A20260089629", "18", 0⟩, ⟨"§ 6, stk. 1", "A20260089629", "20", 1⟩, ⟨"§ 7, stk. 1", "A20260089629", "21", 0⟩, ⟨"§ 7, stk. 1", "A20260089629", "16", 0⟩, ⟨"§ 7, stk. 3", "A20260089629", "15", 2⟩, ⟨"§ 8", "A20260089629", "16", 0⟩, ⟨"§ 8", "A20260089629", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "18", 5⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20210217605
