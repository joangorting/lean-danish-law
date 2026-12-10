import DkLaw.Basic
import DkLaw.D.A20170012629
import DkLaw.D.A20260084229

namespace DkLaw.C.B20170143305
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 2", "A20170012629", "2", 1⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260084229", "27", 2⟩, ⟨"§ 1, stk. 2", "A20260084229", "27", 3⟩, ⟨"§ 1, stk. 2", "A20260084229", "28", 1⟩, ⟨"§ 1, stk. 2", "A20260084229", "28", 2⟩, ⟨"§ 1, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 1, stk. 2", "A20260084229", "30", 0⟩, ⟨"§ 1, stk. 2", "A20260084229", "41", 0⟩, ⟨"§ 3", "A20260084229", "27", 0⟩, ⟨"§ 3", "A20260084229", "28", 0⟩, ⟨"§ 3", "A20260084229", "33", 0⟩, ⟨"§ 4, stk. 3", "A20260084229", "11", 0⟩, ⟨"§ 5, stk. 1", "A20260084229", "3", 1⟩, ⟨"§ 9", "A20260084229", "28", 0⟩, ⟨"§ 9", "A20260084229", "30", 0⟩, ⟨"§ 9", "A20260084229", "33", 0⟩, ⟨"§ 10", "A20260084229", "28", 0⟩, ⟨"§ 10", "A20260084229", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20170143305
