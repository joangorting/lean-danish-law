import DkLaw.Basic
import DkLaw.D.A20190079729
import DkLaw.D.A20240005329

namespace DkLaw.C.B20120101005
open DkLaw

def extRefs_A20190079729_0 : List ExtParaRef := [⟨"§ 25, stk. 3", "A20190079729", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20190079729", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20190079729", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20190079729", "3 f", 1⟩, ⟨"Indledning (hjemmel)", "A20190079729", "3 f", 2⟩, ⟨"Indledning (hjemmel)", "A20190079729", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20190079729", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20190079729", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20190079729", "9", 4⟩]
def expectedExtFaults_A20190079729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190079729 § 3 f", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20190079729 § 3 f", "repealed_para"⟩]
theorem ext_verified_A20190079729_0 : checkExtParaRefsTo DkLaw.D.A20190079729.law extRefs_A20190079729_0 = expectedExtFaults_A20190079729_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240005329", "2", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

end DkLaw.C.B20120101005
