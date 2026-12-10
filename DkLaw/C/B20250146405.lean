import DkLaw.Basic
import DkLaw.D.A20250020629
import DkLaw.D.A20260043329
import DkLaw.D.B20160096205
import DkLaw.D.B20240052005

namespace DkLaw.C.B20250146405
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1", "A20250020629", "29", 0⟩, ⟨"§ 1", "A20250020629", "34", 0⟩, ⟨"§ 1", "A20250020629", "35 b", 0⟩, ⟨"§ 2", "A20250020629", "1 a", 0⟩, ⟨"§ 2", "A20250020629", "1", 2⟩, ⟨"§ 3, stk. 4", "A20250020629", "1", 5⟩, ⟨"§ 4, stk. 2", "A20250020629", "1", 2⟩, ⟨"§ 5, stk. 2", "A20250020629", "13", 0⟩, ⟨"§ 11, stk. 1", "A20250020629", "35", 2⟩, ⟨"§ 15, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 22, stk. 2", "A20250020629", "29", 4⟩, ⟨"§ 26, stk. 1", "A20250020629", "28", 0⟩, ⟨"§ 26, stk. 1", "A20250020629", "1", 2⟩, ⟨"§ 26, stk. 1", "A20250020629", "13", 2⟩, ⟨"§ 26, stk. 1", "A20250020629", "13", 3⟩, ⟨"§ 26, stk. 1", "A20250020629", "13", 4⟩, ⟨"§ 26, stk. 1", "A20250020629", "13", 5⟩, ⟨"§ 26, stk. 1", "A20250020629", "4", 0⟩, ⟨"§ 27, stk. 3", "A20250020629", "1", 2⟩, ⟨"§ 30, stk. 1", "A20250020629", "29", 4⟩, ⟨"§ 30, stk. 1", "A20250020629", "35", 6⟩, ⟨"§ 31, stk. 3", "A20250020629", "37", 0⟩, ⟨"§ 36, stk. 1", "A20250020629", "1 a", 0⟩, ⟨"§ 36, stk. 1", "A20250020629", "1", 5⟩, ⟨"§ 36, stk. 2", "A20250020629", "1 a", 0⟩, ⟨"§ 36, stk. 2", "A20250020629", "1", 5⟩, ⟨"§ 47, stk. 4", "A20250020629", "1", 2⟩, ⟨"§ 47, stk. 4", "A20250020629", "4", 0⟩, ⟨"§ 47, stk. 5", "A20250020629", "17", 1⟩, ⟨"§ 51", "A20250020629", "51", 2⟩, ⟨"Indledning (hjemmel)", "A20250020629", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20250020629", "54", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 29, stk. 5", "A20260043329", "26", 1⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

def extRefs_B20160096205_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "B20160096205", "3", 0⟩]
def expectedExtFaults_B20160096205_0 : List ParaFault := []
theorem ext_verified_B20160096205_0 : checkExtParaRefsTo DkLaw.D.B20160096205.law extRefs_B20160096205_0 = expectedExtFaults_B20160096205_0 := by decide +kernel

def extRefs_B20240052005_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20240052005", "7", 2⟩]
def expectedExtFaults_B20240052005_0 : List ParaFault := []
theorem ext_verified_B20240052005_0 : checkExtParaRefsTo DkLaw.D.B20240052005.law extRefs_B20240052005_0 = expectedExtFaults_B20240052005_0 := by decide +kernel

end DkLaw.C.B20250146405
