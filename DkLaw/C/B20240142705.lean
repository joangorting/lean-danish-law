import DkLaw.Basic
import DkLaw.D.A20250020629
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20240142705
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20250020629", "10", 5⟩, ⟨"§ 1, stk. 5", "A20250020629", "11", 1⟩, ⟨"§ 9, stk. 1", "A20250020629", "16", 0⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "5", 1⟩, ⟨"§ 2, stk. 3", "A20260043229", "5", 1⟩, ⟨"§ 3, stk. 1", "A20260043229", "5", 1⟩, ⟨"§ 4, stk. 1", "A20260043229", "5", 1⟩, ⟨"§ 9, stk. 3", "A20260043229", "199", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "199", 13⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260046829", "3", 1⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20240142705
