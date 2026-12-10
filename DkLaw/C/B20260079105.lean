import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230153330
import DkLaw.D.A20240115029
import DkLaw.D.A20250129429

namespace DkLaw.C.B20260079105
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230153330_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230153330", "2", 4⟩, ⟨"§ 3, stk. 1", "A20230153330", "3", 4⟩]
def expectedExtFaults_A20230153330_0 : List ParaFault := []
theorem ext_verified_A20230153330_0 : checkExtParaRefsTo DkLaw.D.A20230153330.law extRefs_A20230153330_0 = expectedExtFaults_A20230153330_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240115029", "14", 1⟩, ⟨"§ 2, stk. 1", "A20240115029", "14", 2⟩, ⟨"§ 2, stk. 1", "A20240115029", "14", 3⟩, ⟨"§ 2, stk. 1", "A20240115029", "14", 4⟩, ⟨"§ 2, stk. 2", "A20240115029", "14", 5⟩, ⟨"§ 3, stk. 1", "A20240115029", "24 a", 0⟩, ⟨"§ 3, stk. 1", "A20240115029", "23 j", 0⟩, ⟨"§ 3, stk. 1", "A20240115029", "15 f", 1⟩, ⟨"§ 4", "A20240115029", "1", 2⟩, ⟨"§ 5, stk. 2", "A20240115029", "13", 0⟩, ⟨"§ 5, stk. 2", "A20240115029", "16 a", 2⟩, ⟨"§ 5, stk. 2", "A20240115029", "24 a", 0⟩, ⟨"§ 5, stk. 2", "A20240115029", "14 b", 0⟩, ⟨"§ 5, stk. 2", "A20240115029", "18 b", 0⟩, ⟨"§ 5, stk. 2", "A20240115029", "12", 6⟩, ⟨"§ 5, stk. 2", "A20240115029", "15 f", 0⟩, ⟨"§ 5, stk. 3", "A20240115029", "15", 3⟩, ⟨"§ 5, stk. 4", "A20240115029", "22", 0⟩, ⟨"§ 8, stk. 1", "A20240115029", "14", 6⟩, ⟨"§ 14, stk. 3", "A20240115029", "13", 5⟩, ⟨"§ 18, stk. 1", "A20240115029", "1", 2⟩, ⟨"§ 19, stk. 4", "A20240115029", "14 a", 2⟩, ⟨"§ 22, stk. 3", "A20240115029", "15 a", 3⟩, ⟨"§ 22, stk. 3", "A20240115029", "23 d", 0⟩, ⟨"§ 22, stk. 3", "A20240115029", "23 i", 0⟩, ⟨"Indledning (hjemmel)", "A20240115029", "14", 7⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := [⟨"§ 4", "A20240115029 § 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 18, stk. 1", "A20240115029 § 1, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 22, stk. 1", "A20250129429", "152 c", 0⟩, ⟨"§ 22, stk. 1", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20260079105
