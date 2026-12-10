import DkLaw.Basic
import DkLaw.D.A20230017929
import DkLaw.D.A20260011829
import DkLaw.D.A20260043229

namespace DkLaw.C.B20230162705
open DkLaw

def extRefs_A20230017929_0 : List ExtParaRef := [⟨"§ 11", "A20230017929", "4", 0⟩]
def expectedExtFaults_A20230017929_0 : List ParaFault := []
theorem ext_verified_A20230017929_0 : checkExtParaRefsTo DkLaw.D.A20230017929.law extRefs_A20230017929_0 = expectedExtFaults_A20230017929_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260011829", "108", 2⟩, ⟨"§ 13, stk. 1", "A20260011829", "105", 1⟩, ⟨"§ 13, stk. 1", "A20260011829", "106", 4⟩, ⟨"§ 13, stk. 2", "A20260011829", "107", 3⟩, ⟨"§ 15", "A20260011829", "105", 1⟩, ⟨"§ 15", "A20260011829", "108", 1⟩, ⟨"§ 18", "A20260011829", "105", 1⟩, ⟨"§ 21, stk. 2", "A20260011829", "1", 0⟩, ⟨"§ 21, stk. 3", "A20260011829", "1", 0⟩, ⟨"§ 21, stk. 4", "A20260011829", "1", 0⟩, ⟨"§ 21, stk. 4", "A20260011829", "105", 2⟩, ⟨"§ 21, stk. 5", "A20260011829", "1", 0⟩, ⟨"§ 21, stk. 6", "A20260011829", "1", 0⟩, ⟨"§ 24, stk. 1", "A20260011829", "105", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "105", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "106", 7⟩, ⟨"Indledning (hjemmel)", "A20260011829", "107", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "107", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "115 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "115 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "115 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20260043229", "18", 2⟩, ⟨"§ 29", "A20260043229", "18", 0⟩, ⟨"§ 29", "A20260043229", "18", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 25, stk. 2", "A20260043229 § 18", "repealed_para"⟩, ⟨"§ 29", "A20260043229 § 18", "repealed_para"⟩, ⟨"§ 29", "A20260043229 § 18", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20230162705
