import DkLaw.Basic
import DkLaw.D.A20170167130
import DkLaw.D.A20210087630
import DkLaw.D.A20260079329

namespace DkLaw.C.B20250078105
open DkLaw

def extRefs_A20170167130_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20170167130", "1", 0⟩, ⟨"§ 3, stk. 2", "A20170167130", "4", 0⟩]
def expectedExtFaults_A20170167130_0 : List ParaFault := []
theorem ext_verified_A20170167130_0 : checkExtParaRefsTo DkLaw.D.A20170167130.law extRefs_A20170167130_0 = expectedExtFaults_A20170167130_0 := by decide +kernel

def extRefs_A20210087630_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20210087630", "1", 0⟩, ⟨"§ 3, stk. 3", "A20210087630", "4", 0⟩]
def expectedExtFaults_A20210087630_0 : List ParaFault := []
theorem ext_verified_A20210087630_0 : checkExtParaRefsTo DkLaw.D.A20210087630.law extRefs_A20210087630_0 = expectedExtFaults_A20210087630_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "14", 5⟩, ⟨"§ 1, stk. 1", "A20260079329", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "14", 11⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20250078105
