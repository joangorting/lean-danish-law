import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20190079729

namespace DkLaw.C.B20080019505
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160117829", "25 f", 4⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20190079729_0 : List ExtParaRef := [⟨"§ 1", "A20190079729", "5", 1⟩, ⟨"§ 1", "A20190079729", "5", 2⟩, ⟨"§ 1", "A20190079729", "5", 3⟩, ⟨"§ 1", "A20190079729", "5", 4⟩, ⟨"§ 17, stk. 2", "A20190079729", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20190079729", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20190079729", "6", 5⟩, ⟨"Indledning (hjemmel)", "A20190079729", "6", 6⟩, ⟨"Indledning (hjemmel)", "A20190079729", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20190079729", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20190079729", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20190079729", "8", 3⟩]
def expectedExtFaults_A20190079729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190079729 § 7, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20190079729_0 : checkExtParaRefsTo DkLaw.D.A20190079729.law extRefs_A20190079729_0 = expectedExtFaults_A20190079729_0 := by decide +kernel

end DkLaw.C.B20080019505
