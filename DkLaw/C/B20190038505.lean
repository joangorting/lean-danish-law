import DkLaw.Basic
import DkLaw.D.A20240005329
import DkLaw.D.A20250129829
import DkLaw.D.B20250060205

namespace DkLaw.C.B20190038505
open DkLaw

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 7", "A20240005329", "36", 4⟩, ⟨"§ 10, stk. 4", "A20240005329", "36", 2⟩, ⟨"Indledning (hjemmel)", "A20240005329", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20240005329", "40", 1⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20250129829", "325", 0⟩, ⟨"§ 11, stk. 3", "A20250129829", "326", 0⟩, ⟨"§ 11, stk. 3", "A20250129829", "328", 1⟩, ⟨"§ 11, stk. 3", "A20250129829", "328", 2⟩, ⟨"§ 11, stk. 3", "A20250129829", "328", 3⟩, ⟨"§ 11, stk. 3", "A20250129829", "328", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_B20250060205_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20250060205", "36", 0⟩, ⟨"§ 8", "B20250060205", "27", 0⟩, ⟨"§ 8", "B20250060205", "28", 0⟩, ⟨"§ 9, stk. 2", "B20250060205", "40", 0⟩, ⟨"§ 9, stk. 5", "B20250060205", "39", 0⟩]
def expectedExtFaults_B20250060205_0 : List ParaFault := []
theorem ext_verified_B20250060205_0 : checkExtParaRefsTo DkLaw.D.B20250060205.law extRefs_B20250060205_0 = expectedExtFaults_B20250060205_0 := by decide +kernel

end DkLaw.C.B20190038505
