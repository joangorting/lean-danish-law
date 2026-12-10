import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829
import DkLaw.D.B20230024505

namespace DkLaw.C.B20240076005
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2", "A20260043229", "5", 6⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046829", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20260046829", "190", 5⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

def extRefs_B20230024505_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "B20230024505", "4", 0⟩]
def expectedExtFaults_B20230024505_0 : List ParaFault := []
theorem ext_verified_B20230024505_0 : checkExtParaRefsTo DkLaw.D.B20230024505.law extRefs_B20230024505_0 = expectedExtFaults_B20230024505_0 := by decide +kernel

end DkLaw.C.B20240076005
