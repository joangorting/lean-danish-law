import DkLaw.Basic
import DkLaw.D.A20170167130
import DkLaw.D.A20210087630
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260052405
open DkLaw

def extRefs_A20170167130_0 : List ExtParaRef := [⟨"§ 3", "A20170167130", "1", 0⟩, ⟨"§ 3", "A20170167130", "4", 0⟩]
def expectedExtFaults_A20170167130_0 : List ParaFault := []
theorem ext_verified_A20170167130_0 : checkExtParaRefsTo DkLaw.D.A20170167130.law extRefs_A20170167130_0 = expectedExtFaults_A20170167130_0 := by decide +kernel

def extRefs_A20210087630_0 : List ExtParaRef := [⟨"§ 3", "A20210087630", "1", 0⟩, ⟨"§ 3", "A20210087630", "4", 0⟩]
def expectedExtFaults_A20210087630_0 : List ParaFault := []
theorem ext_verified_A20210087630_0 : checkExtParaRefsTo DkLaw.D.A20210087630.law extRefs_A20210087630_0 = expectedExtFaults_A20210087630_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 3", "A20260080829", "77 a", 0⟩, ⟨"§ 3", "A20260080829", "74 a", 5⟩, ⟨"§ 3", "A20260080829", "74 a", 3⟩, ⟨"§ 4, stk. 2", "A20260080829", "74 a", 5⟩, ⟨"§ 8, stk. 2", "A20260080829", "74", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "91", 11⟩, ⟨"Indledning (hjemmel)", "A20260080829", "91", 13⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260052405
