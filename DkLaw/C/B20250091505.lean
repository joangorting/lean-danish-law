import DkLaw.Basic
import DkLaw.D.A20230017929
import DkLaw.D.A20240032729
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250091505
open DkLaw

def extRefs_A20230017929_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230017929", "2", 2⟩, ⟨"§ 4, stk. 1", "A20230017929", "3", 0⟩, ⟨"§ 4, stk. 1", "A20230017929", "4", 0⟩]
def expectedExtFaults_A20230017929_0 : List ParaFault := []
theorem ext_verified_A20230017929_0 : checkExtParaRefsTo DkLaw.D.A20230017929.law extRefs_A20230017929_0 = expectedExtFaults_A20230017929_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240032729", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20240032729", "17", 2⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 53, stk. 1", "A20260011829", "82", 8⟩, ⟨"§ 55, stk. 1", "A20260011829", "134 d", 1⟩, ⟨"§ 58, stk. 2", "A20260011829", "118", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "82", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "82", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "82", 6⟩, ⟨"Indledning (hjemmel)", "A20260011829", "82", 7⟩, ⟨"Indledning (hjemmel)", "A20260011829", "82", 8⟩, ⟨"Indledning (hjemmel)", "A20260011829", "82", 10⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 e", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250091505
