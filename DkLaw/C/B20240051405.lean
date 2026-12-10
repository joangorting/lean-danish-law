import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20170002329

namespace DkLaw.C.B20240051405
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 36", "A20120010129", "2", 0⟩, ⟨"§ 36", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20170002329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20170002329", "1", 0⟩, ⟨"§ 3, stk. 1", "A20170002329", "4", 1⟩, ⟨"§ 3, stk. 1", "A20170002329", "4", 3⟩, ⟨"§ 3, stk. 2", "A20170002329", "9", 2⟩, ⟨"§ 21, stk. 2", "A20170002329", "11", 0⟩, ⟨"§ 41", "A20170002329", "11", 0⟩, ⟨"§ 47", "A20170002329", "17", 2⟩, ⟨"§ 47", "A20170002329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20170002329", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20170002329", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20170002329", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20170002329", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20170002329", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20170002329", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20170002329", "17", 4⟩]
def expectedExtFaults_A20170002329_0 : List ParaFault := []
theorem ext_verified_A20170002329_0 : checkExtParaRefsTo DkLaw.D.A20170002329.law extRefs_A20170002329_0 = expectedExtFaults_A20170002329_0 := by decide +kernel

end DkLaw.C.B20240051405
