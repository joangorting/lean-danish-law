import DkLaw.Basic
import DkLaw.D.A20230017929
import DkLaw.D.A20250077430
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260100705
open DkLaw

def extRefs_A20230017929_0 : List ExtParaRef := [⟨"§ 3", "A20230017929", "2", 0⟩, ⟨"§ 3", "A20230017929", "4", 0⟩, ⟨"§ 21, stk. 1", "A20230017929", "7 f", 0⟩]
def expectedExtFaults_A20230017929_0 : List ParaFault := []
theorem ext_verified_A20230017929_0 : checkExtParaRefsTo DkLaw.D.A20230017929.law extRefs_A20230017929_0 = expectedExtFaults_A20230017929_0 := by decide +kernel

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 40", "A20250077430", "7", 0⟩, ⟨"§ 41", "A20250077430", "8", 0⟩, ⟨"§ 49, stk. 3", "A20250077430", "7", 0⟩, ⟨"§ 58, stk. 1", "A20250077430", "12", 1⟩, ⟨"§ 60, stk. 2", "A20250077430", "10", 1⟩, ⟨"§ 63, stk. 1", "A20250077430", "12", 1⟩, ⟨"§ 82, stk. 4", "A20250077430", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20250077430", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20250077430", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20250077430", "14", 4⟩, ⟨"Indledning (hjemmel)", "A20250077430", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "36", 4⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "70", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124 q", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260100705
