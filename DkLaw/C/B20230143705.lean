import DkLaw.Basic
import DkLaw.D.A20210272929
import DkLaw.D.A20240020929
import DkLaw.D.A20240104029
import DkLaw.D.A20250122829
import DkLaw.D.B20230143505

namespace DkLaw.C.B20230143705
open DkLaw

def extRefs_A20210272929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20210272929", "4", 3⟩, ⟨"§ 4, stk. 1", "A20210272929", "4", 4⟩, ⟨"§ 4, stk. 2", "A20210272929", "4", 2⟩, ⟨"§ 4, stk. 3", "A20210272929", "4", 1⟩, ⟨"§ 4, stk. 5", "A20210272929", "4", 1⟩, ⟨"§ 4, stk. 5", "A20210272929", "4", 2⟩, ⟨"§ 4, stk. 6", "A20210272929", "4", 2⟩, ⟨"§ 5, stk. 1", "A20210272929", "6", 0⟩, ⟨"§ 5, stk. 1", "A20210272929", "6 a", 0⟩, ⟨"§ 5, stk. 1", "A20210272929", "6 b", 0⟩, ⟨"§ 6", "A20210272929", "6 b", 0⟩, ⟨"§ 10", "A20210272929", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20210272929", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20210272929", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20210272929", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20210272929", "4", 7⟩, ⟨"Indledning (hjemmel)", "A20210272929", "6 b", 6⟩, ⟨"Indledning (hjemmel)", "A20210272929", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20210272929", "20", 0⟩]
def expectedExtFaults_A20210272929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20210272929 § 4, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20210272929_0 : checkExtParaRefsTo DkLaw.D.A20210272929.law extRefs_A20210272929_0 = expectedExtFaults_A20210272929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240020929", "47", 4⟩, ⟨"§ 4, stk. 6", "A20240020929", "38", 1⟩, ⟨"§ 4, stk. 6", "A20240020929", "37", 7⟩, ⟨"§ 11, stk. 4", "A20240020929", "38", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "A20240104029", "8", 3⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_B20230143505_0 : List ExtParaRef := [⟨"§ 4, stk. 7", "B20230143505", "17", 1⟩, ⟨"§ 4, stk. 7", "B20230143505", "17", 2⟩, ⟨"§ 11, stk. 3", "B20230143505", "17", 1⟩]
def expectedExtFaults_B20230143505_0 : List ParaFault := []
theorem ext_verified_B20230143505_0 : checkExtParaRefsTo DkLaw.D.B20230143505.law extRefs_B20230143505_0 = expectedExtFaults_B20230143505_0 := by decide +kernel

end DkLaw.C.B20230143705
