import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20230128429
import DkLaw.D.A20240020929
import DkLaw.D.A20250064929
import DkLaw.D.B20110122905

namespace DkLaw.C.B20110123005
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20200135329", "9", 2⟩, ⟨"§ 1, stk. 5", "A20200135329", "9", 4⟩, ⟨"§ 2, stk. 1", "A20200135329", "9", 2⟩, ⟨"§ 2, stk. 1", "A20200135329", "9", 4⟩, ⟨"§ 3, stk. 1", "A20200135329", "9 c", 0⟩, ⟨"§ 3, stk. 2", "A20200135329", "9", 2⟩, ⟨"§ 3, stk. 2", "A20200135329", "9", 4⟩, ⟨"§ 11", "A20200135329", "7", 0⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20230128429_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20230128429", "11", 0⟩, ⟨"§ 1, stk. 6", "A20230128429", "11", 3⟩]
def expectedExtFaults_A20230128429_0 : List ParaFault := []
theorem ext_verified_A20230128429_0 : checkExtParaRefsTo DkLaw.D.A20230128429.law extRefs_A20230128429_0 = expectedExtFaults_A20230128429_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 9", "A20240020929", "4", 0⟩, ⟨"§ 9", "A20240020929", "10", 0⟩, ⟨"§ 9", "A20240020929", "13", 0⟩, ⟨"§ 9", "A20240020929", "27", 0⟩, ⟨"§ 9", "A20240020929", "30", 0⟩, ⟨"§ 10, stk. 1", "A20240020929", "37", 0⟩, ⟨"§ 10, stk. 1", "A20240020929", "41 a", 0⟩, ⟨"§ 10, stk. 1", "A20240020929", "34", 1⟩, ⟨"§ 10, stk. 2", "A20240020929", "42", 2⟩, ⟨"§ 10, stk. 2", "A20240020929", "42", 3⟩, ⟨"§ 10, stk. 2", "A20240020929", "42", 4⟩, ⟨"§ 10, stk. 2", "A20240020929", "42", 5⟩, ⟨"§ 13, stk. 3", "A20240020929", "47", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250064929", "10", 0⟩, ⟨"§ 1, stk. 6", "A20250064929", "10", 4⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

def extRefs_B20110122905_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20110122905", "1", 2⟩, ⟨"§ 1, stk. 2", "B20110122905", "27", 2⟩, ⟨"§ 3, stk. 2", "B20110122905", "1", 2⟩, ⟨"§ 14", "B20110122905", "27", 4⟩, ⟨"§ 15, stk. 2", "B20110122905", "1", 2⟩]
def expectedExtFaults_B20110122905_0 : List ParaFault := []
theorem ext_verified_B20110122905_0 : checkExtParaRefsTo DkLaw.D.B20110122905.law extRefs_B20110122905_0 = expectedExtFaults_B20110122905_0 := by decide +kernel

end DkLaw.C.B20110123005
