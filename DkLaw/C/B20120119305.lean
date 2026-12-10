import DkLaw.Basic
import DkLaw.D.A20240124329
import DkLaw.D.B20120137005

namespace DkLaw.C.B20120119305
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240124329", "15 c", 0⟩, ⟨"§ 1, stk. 4", "A20240124329", "15 c", 1⟩, ⟨"§ 2, stk. 3", "A20240124329", "15 c", 0⟩, ⟨"§ 3", "A20240124329", "15 c", 0⟩, ⟨"§ 4, stk. 1", "A20240124329", "15 c", 0⟩, ⟨"§ 4, stk. 4", "A20240124329", "41", 0⟩, ⟨"§ 4, stk. 4", "A20240124329", "30", 0⟩, ⟨"§ 4, stk. 5", "A20240124329", "30", 0⟩, ⟨"§ 5, stk. 1", "A20240124329", "15 d", 0⟩, ⟨"§ 5, stk. 3", "A20240124329", "15 d", 1⟩, ⟨"§ 5, stk. 4", "A20240124329", "15 d", 1⟩, ⟨"§ 5, stk. 5", "A20240124329", "15 d", 1⟩, ⟨"§ 5, stk. 6", "A20240124329", "15 d", 4⟩, ⟨"§ 9", "A20240124329", "57", 2⟩, ⟨"Indledning (hjemmel)", "A20240124329", "15 c", 7⟩, ⟨"Indledning (hjemmel)", "A20240124329", "15 d", 6⟩, ⟨"Indledning (hjemmel)", "A20240124329", "20", 5⟩, ⟨"Indledning (hjemmel)", "A20240124329", "32", 4⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_B20120137005_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "B20120137005", "2", 0⟩, ⟨"§ 5, stk. 7", "B20120137005", "2", 1⟩]
def expectedExtFaults_B20120137005_0 : List ParaFault := []
theorem ext_verified_B20120137005_0 : checkExtParaRefsTo DkLaw.D.B20120137005.law extRefs_B20120137005_0 = expectedExtFaults_B20120137005_0 := by decide +kernel

end DkLaw.C.B20120119305
