import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20220002929
import DkLaw.D.A20230128429
import DkLaw.D.A20240020929
import DkLaw.D.A20250064929
import DkLaw.D.A20250129429
import DkLaw.D.A20260084929

namespace DkLaw.C.A20250060429
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20200135329", "7", 6⟩, ⟨"§ 9, stk. 15", "A20200135329", "7", 6⟩, ⟨"§ 9, stk. 15", "A20200135329", "7", 7⟩, ⟨"§ 9, stk. 15", "A20200135329", "7 b", 1⟩, ⟨"§ 9, stk. 15", "A20200135329", "7 b", 2⟩, ⟨"§ 9, stk. 15", "A20200135329", "7 b", 3⟩, ⟨"§ 9, stk. 15", "A20200135329", "7 b", 4⟩, ⟨"§ 9 a, stk. 2", "A20200135329", "7 b", 0⟩, ⟨"§ 9 a, stk. 4", "A20200135329", "7", 6⟩, ⟨"§ 9 a, stk. 4", "A20200135329", "7", 7⟩, ⟨"§ 9 a, stk. 4", "A20200135329", "7 b", 1⟩, ⟨"§ 9 a, stk. 4", "A20200135329", "7 b", 2⟩, ⟨"§ 9 a, stk. 4", "A20200135329", "7 b", 3⟩, ⟨"§ 11 a, stk. 1", "A20200135329", "9 a", 1⟩, ⟨"§ 11 a, stk. 1", "A20200135329", "9 a", 3⟩, ⟨"§ 11 a, stk. 1", "A20200135329", "9 a", 6⟩, ⟨"§ 11 a, stk. 1", "A20200135329", "9 b", 0⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20220002929", "4", 0⟩, ⟨"§ 9, stk. 8", "A20220002929", "5", 0⟩, ⟨"§ 13, stk. 2", "A20220002929", "29", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20230128429_0 : List ExtParaRef := [⟨"§ 9, stk. 15", "A20230128429", "11", 6⟩, ⟨"§ 9, stk. 15", "A20230128429", "11", 7⟩, ⟨"§ 9, stk. 15", "A20230128429", "11 f", 1⟩, ⟨"§ 9, stk. 15", "A20230128429", "11 f", 2⟩, ⟨"§ 9, stk. 15", "A20230128429", "11 f", 3⟩, ⟨"§ 9, stk. 15", "A20230128429", "11 f", 4⟩, ⟨"§ 9 a, stk. 4", "A20230128429", "11", 6⟩, ⟨"§ 9 a, stk. 4", "A20230128429", "11", 7⟩, ⟨"§ 9 a, stk. 4", "A20230128429", "11 f", 1⟩, ⟨"§ 9 a, stk. 4", "A20230128429", "11 f", 2⟩, ⟨"§ 9 a, stk. 4", "A20230128429", "11 f", 3⟩, ⟨"§ 11, stk. 9", "A20230128429", "11", 1⟩]
def expectedExtFaults_A20230128429_0 : List ParaFault := []
theorem ext_verified_A20230128429_0 : checkExtParaRefsTo DkLaw.D.A20230128429.law extRefs_A20230128429_0 = expectedExtFaults_A20230128429_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20240020929", "37", 7⟩, ⟨"§ 11, stk. 2", "A20240020929", "37", 8⟩, ⟨"§ 12, stk. 6", "A20240020929", "38", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250064929", "1", 0⟩, ⟨"§ 7, stk. 2", "A20250064929", "3", 5⟩, ⟨"§ 7, stk. 2", "A20250064929", "3", 4⟩, ⟨"§ 9, stk. 15", "A20250064929", "8", 4⟩, ⟨"§ 9, stk. 15", "A20250064929", "8", 5⟩, ⟨"§ 9, stk. 15", "A20250064929", "8 a", 1⟩, ⟨"§ 9, stk. 15", "A20250064929", "8 a", 2⟩, ⟨"§ 9, stk. 15", "A20250064929", "8 a", 3⟩, ⟨"§ 9, stk. 15", "A20250064929", "8 a", 4⟩, ⟨"§ 9 a, stk. 4", "A20250064929", "8", 4⟩, ⟨"§ 9 a, stk. 4", "A20250064929", "8", 5⟩, ⟨"§ 9 a, stk. 4", "A20250064929", "8 a", 1⟩, ⟨"§ 9 a, stk. 4", "A20250064929", "8 a", 2⟩, ⟨"§ 9 a, stk. 4", "A20250064929", "8 a", 3⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 25, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20260084929", "4", 2⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.A20250060429
