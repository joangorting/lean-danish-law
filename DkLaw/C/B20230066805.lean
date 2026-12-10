import DkLaw.Basic
import DkLaw.D.A20250154229
import DkLaw.D.A20260043229

namespace DkLaw.C.B20230066805
open DkLaw

def extRefs_A20250154229_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20250154229", "1 a", 0⟩, ⟨"§ 16, stk. 1", "A20250154229", "2 d", 1⟩, ⟨"§ 17, stk. 1", "A20250154229", "2 d", 1⟩, ⟨"§ 32, stk. 1", "A20250154229", "2 e", 0⟩, ⟨"§ 44, stk. 2", "A20250154229", "2 i", 0⟩, ⟨"§ 48, stk. 2", "A20250154229", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20250154229", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20250154229", "14", 2⟩]
def expectedExtFaults_A20250154229_0 : List ParaFault := []
theorem ext_verified_A20250154229_0 : checkExtParaRefsTo DkLaw.D.A20250154229.law extRefs_A20250154229_0 = expectedExtFaults_A20250154229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20260043229", "124", 1⟩, ⟨"§ 20, stk. 2", "A20260043229", "124", 2⟩, ⟨"§ 20, stk. 2", "A20260043229", "124", 3⟩, ⟨"§ 20, stk. 2", "A20260043229", "124", 4⟩, ⟨"§ 20, stk. 2", "A20260043229", "124", 5⟩, ⟨"§ 20, stk. 2", "A20260043229", "124", 7⟩, ⟨"§ 20, stk. 3", "A20260043229", "124", 3⟩, ⟨"§ 20, stk. 5", "A20260043229", "124", 3⟩, ⟨"§ 24, stk. 2", "A20260043229", "153", 0⟩, ⟨"§ 52, stk. 1", "A20260043229", "373", 1⟩, ⟨"§ 52, stk. 1", "A20260043229", "373", 2⟩, ⟨"§ 52, stk. 1", "A20260043229", "373", 3⟩, ⟨"§ 52, stk. 3", "A20260043229", "373", 10⟩, ⟨"§ 52, stk. 4", "A20260043229", "373 a", 1⟩, ⟨"§ 52, stk. 4", "A20260043229", "374", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20230066805
