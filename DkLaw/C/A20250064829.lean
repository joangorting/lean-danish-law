import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20220002929
import DkLaw.D.A20230128429
import DkLaw.D.A20240020929
import DkLaw.D.A20250060429
import DkLaw.D.A20250064929
import DkLaw.D.A20250129429
import DkLaw.D.A20260084929

namespace DkLaw.C.A20250064829
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20200135329", "7", 6⟩, ⟨"§ 7, stk. 9", "A20200135329", "7", 6⟩, ⟨"§ 7, stk. 9", "A20200135329", "7", 7⟩, ⟨"§ 7, stk. 9", "A20200135329", "7 b", 1⟩, ⟨"§ 7, stk. 9", "A20200135329", "7 b", 2⟩, ⟨"§ 7, stk. 9", "A20200135329", "7 b", 3⟩, ⟨"§ 7, stk. 9", "A20200135329", "7 b", 4⟩, ⟨"§ 7 b, stk. 2", "A20200135329", "7 b", 0⟩, ⟨"§ 7 b, stk. 4", "A20200135329", "7", 6⟩, ⟨"§ 7 b, stk. 4", "A20200135329", "7", 7⟩, ⟨"§ 7 b, stk. 4", "A20200135329", "7 b", 1⟩, ⟨"§ 7 b, stk. 4", "A20200135329", "7 b", 2⟩, ⟨"§ 7 b, stk. 4", "A20200135329", "7 b", 3⟩, ⟨"§ 8 a, stk. 1", "A20200135329", "9 a", 1⟩, ⟨"§ 8 a, stk. 1", "A20200135329", "9 a", 3⟩, ⟨"§ 8 a, stk. 1", "A20200135329", "9 a", 6⟩, ⟨"§ 8 a, stk. 1", "A20200135329", "9 b", 0⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20220002929_0 : List ExtParaRef := [⟨"§ 7 a, stk. 1", "A20220002929", "4", 0⟩, ⟨"§ 10, stk. 2", "A20220002929", "29", 0⟩, ⟨"§ 10, stk. 2", "A20220002929", "10 a", 0⟩]
def expectedExtFaults_A20220002929_0 : List ParaFault := []
theorem ext_verified_A20220002929_0 : checkExtParaRefsTo DkLaw.D.A20220002929.law extRefs_A20220002929_0 = expectedExtFaults_A20220002929_0 := by decide +kernel

def extRefs_A20230128429_0 : List ExtParaRef := [⟨"§ 7, stk. 9", "A20230128429", "11", 6⟩, ⟨"§ 7, stk. 9", "A20230128429", "11", 7⟩, ⟨"§ 7, stk. 9", "A20230128429", "11 f", 1⟩, ⟨"§ 7, stk. 9", "A20230128429", "11 f", 2⟩, ⟨"§ 7, stk. 9", "A20230128429", "11 f", 3⟩, ⟨"§ 7 b, stk. 4", "A20230128429", "11", 6⟩, ⟨"§ 7 b, stk. 4", "A20230128429", "11", 7⟩, ⟨"§ 7 b, stk. 4", "A20230128429", "11 f", 1⟩, ⟨"§ 7 b, stk. 4", "A20230128429", "11 f", 2⟩, ⟨"§ 7 b, stk. 4", "A20230128429", "11 f", 3⟩, ⟨"§ 8, stk. 8", "A20230128429", "11", 1⟩]
def expectedExtFaults_A20230128429_0 : List ParaFault := []
theorem ext_verified_A20230128429_0 : checkExtParaRefsTo DkLaw.D.A20230128429.law extRefs_A20230128429_0 = expectedExtFaults_A20230128429_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240020929", "37", 7⟩, ⟨"§ 8, stk. 2", "A20240020929", "37", 8⟩, ⟨"§ 9, stk. 6", "A20240020929", "38", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20250060429", "32 a", 0⟩, ⟨"§ 7, stk. 3", "A20250060429", "32 a", 0⟩, ⟨"§ 7, stk. 9", "A20250060429", "9", 4⟩, ⟨"§ 7, stk. 9", "A20250060429", "9", 5⟩, ⟨"§ 7, stk. 9", "A20250060429", "9 a", 1⟩, ⟨"§ 7, stk. 9", "A20250060429", "9 a", 2⟩, ⟨"§ 7, stk. 9", "A20250060429", "9 a", 3⟩, ⟨"§ 7, stk. 9", "A20250060429", "9 a", 4⟩, ⟨"§ 7 b, stk. 1", "A20250060429", "32 a", 0⟩, ⟨"§ 7 b, stk. 4", "A20250060429", "9", 4⟩, ⟨"§ 7 b, stk. 4", "A20250060429", "9", 5⟩, ⟨"§ 7 b, stk. 4", "A20250060429", "9 a", 1⟩, ⟨"§ 7 b, stk. 4", "A20250060429", "9 a", 2⟩, ⟨"§ 7 b, stk. 4", "A20250060429", "9 a", 3⟩, ⟨"§ 8, stk. 8", "A20250060429", "32 a", 0⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 5, stk. 15", "A20250064929", "3", 5⟩, ⟨"§ 5, stk. 15", "A20250064929", "3", 4⟩, ⟨"§ 7, stk. 9", "A20250064929", "8", 4⟩, ⟨"§ 7, stk. 9", "A20250064929", "8", 5⟩, ⟨"§ 7, stk. 9", "A20250064929", "8 a", 1⟩, ⟨"§ 7, stk. 9", "A20250064929", "8 a", 2⟩, ⟨"§ 7, stk. 9", "A20250064929", "8 a", 3⟩, ⟨"§ 7, stk. 9", "A20250064929", "8 a", 4⟩, ⟨"§ 7 b, stk. 4", "A20250064929", "8", 4⟩, ⟨"§ 7 b, stk. 4", "A20250064929", "8", 5⟩, ⟨"§ 7 b, stk. 4", "A20250064929", "8 a", 1⟩, ⟨"§ 7 b, stk. 4", "A20250064929", "8 a", 2⟩, ⟨"§ 7 b, stk. 4", "A20250064929", "8 a", 3⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 7, stk. 7", "A20260084929", "4", 2⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

end DkLaw.C.A20250064829
