import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20240039129
import DkLaw.D.A20240039629
import DkLaw.D.A20260038329
import DkLaw.D.A20260095329
import DkLaw.D.B20240051305

namespace DkLaw.C.B20260087405
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240039129", "4", 1⟩, ⟨"§ 3, stk. 1", "A20240039129", "4 b", 0⟩, ⟨"§ 3, stk. 1", "A20240039129", "5", 0⟩, ⟨"§ 3, stk. 1", "A20240039129", "7", 0⟩, ⟨"§ 3, stk. 2", "A20240039129", "4 a", 0⟩, ⟨"§ 5, stk. 1", "A20240039129", "4", 5⟩, ⟨"§ 5, stk. 1", "A20240039129", "4 b", 3⟩, ⟨"§ 6, stk. 1", "A20240039129", "4", 1⟩, ⟨"§ 6, stk. 1", "A20240039129", "5", 0⟩, ⟨"§ 11, stk. 2", "A20240039129", "5", 0⟩, ⟨"§ 20, stk. 1", "A20240039129", "26", 0⟩, ⟨"§ 21, stk. 1", "A20240039129", "4 a", 0⟩, ⟨"§ 21, stk. 1", "A20240039129", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20240039129", "19", 6⟩, ⟨"Indledning (hjemmel)", "A20240039129", "19", 7⟩, ⟨"Indledning (hjemmel)", "A20240039129", "19", 11⟩, ⟨"Indledning (hjemmel)", "A20240039129", "26", 9⟩, ⟨"Indledning (hjemmel)", "A20240039129", "26", 10⟩, ⟨"Indledning (hjemmel)", "A20240039129", "28", 6⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240039129 § 26, stk. 10", "stk_out_of_range"⟩]
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240039629", "33", 0⟩, ⟨"§ 7", "A20240039629", "8", 0⟩, ⟨"§ 7", "A20240039629", "10", 0⟩, ⟨"§ 21, stk. 1", "A20240039629", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "32", 3⟩, ⟨"Indledning (hjemmel)", "A20240039629", "33", 2⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260038329", "6", 12⟩, ⟨"§ 21, stk. 1", "A20260038329", "6", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "6", 12⟩, ⟨"Indledning (hjemmel)", "A20260038329", "8", 6⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "8", 1⟩, ⟨"§ 4, stk. 1", "A20260095329", "8", 2⟩, ⟨"§ 4, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 4, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 4, stk. 1", "A20260095329", "9 m", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "9 a", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "9 i", 6⟩, ⟨"§ 4, stk. 1", "A20260095329", "9 i", 7⟩, ⟨"§ 4, stk. 5", "A20260095329", "9 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20240051305_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20240051305", "2", 0⟩]
def expectedExtFaults_B20240051305_0 : List ParaFault := []
theorem ext_verified_B20240051305_0 : checkExtParaRefsTo DkLaw.D.B20240051305.law extRefs_B20240051305_0 = expectedExtFaults_B20240051305_0 := by decide +kernel

end DkLaw.C.B20260087405
